From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TabFS: Mount your Browser Tabs as a Filesystem
Date: Mon, 08 Feb 2021 21:02:37 +0000
Message-ID: <108154.c775459565@nixpkgs.nixlore.dev>
In-Reply-To: <108154@nixpkgs.nixlore.dev>
References: <108154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108154#issuecomment-775459565
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use chrome or similar, so I've never tried. But the gist you mentioned, includes a parameter for the extension id. You can set the chromeExtensionId, set withChromium to true and the resulting build should have an appropriate com.rsnous.tabfs.json file for chromium.
