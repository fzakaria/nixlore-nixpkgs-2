From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TabFS: Mount your Browser Tabs as a Filesystem
Date: Mon, 08 Feb 2021 20:02:11 +0000
Message-ID: <108154.c775408054@nixpkgs.nixlore.dev>
In-Reply-To: <108154@nixpkgs.nixlore.dev>
References: <108154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108154#issuecomment-775408054
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried @tu-maurice 's gist at https://gist.github.com/tu-maurice/433e233b0b0fd3b1a90b27199269a301

After some fiddling a manifest with the ID, gotten from uploading the extension, to `.config/chromium/NativeMessagingHosts/com.rsnous.tabfs.json`

And setting `TABFS_MOUNT_DIR`,

I got the extension to load and tabs mounted, at least in ungoogled-chromium.

Could we maybe [set the extension id during build](https://developer.chrome.com/docs/extensions/mv2/manifest/key/)?
