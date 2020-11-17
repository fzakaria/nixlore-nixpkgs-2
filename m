From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spice-client-glib-usb-helper: Error setting facl: Operation not permitted
Date: Tue, 17 Nov 2020 13:31:11 +0000
Message-ID: <103981.c728928294@nixpkgs.nixlore.dev>
In-Reply-To: <103981@nixpkgs.nixlore.dev>
References: <103981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103981#issuecomment-728928294
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think its set correctly.
```
$ getcap /run/wrappers/bin/spice-client-glib-usb-acl-helper
/run/wrappers/bin/spice-client-glib-usb-acl-helper cap_fowner,cap_setpcap=ep
```
