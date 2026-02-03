From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tridactyl native messenger does not work.
Date: Tue, 03 Feb 2026 20:13:32 +0000
Message-ID: <160113.c3843431638@nixpkgs.nixlore.dev>
In-Reply-To: <160113@nixpkgs.nixlore.dev>
References: <160113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160113#issuecomment-3843431638
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant with my comment last year was that to make this work, the tridactyl-native package must be patched.

Quoting from [Mozilla docs](https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/Native_messaging):

> The extension must request the "nativeMessaging" [permission](https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/manifest.json/permissions) or [optional permission](https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/manifest.json/optional_permissions) in the manifest.json file. Also, the native application must grant permission for the extension by including the ID in the "allowed_extensions" field of the app manifest.

Instead of using nixExtensions I recommend using the NixOS or home-manager modules.
