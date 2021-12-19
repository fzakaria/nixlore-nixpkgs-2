From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Sun, 19 Dec 2021 13:23:22 +0000
Message-ID: <112046.c997391659@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-997391659
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @WolfangAukang for packaging this into NUR.

After installing from there I _still_ had to do 
```
path/to/net.downloadhelper.coapp install --user
```
Otherwise neither chromium nor FF couldn't find it even after reboot.
