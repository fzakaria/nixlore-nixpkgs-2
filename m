From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python36: 3.6.12 -> 3.6.13; python37: 3.7.9 -> 3.7.10; python27/38/39/310: fix CVE-2021-3177
Date: Tue, 16 Mar 2021 23:16:42 +0000
Message-ID: <113659.c800675113@nixpkgs.nixlore.dev>
In-Reply-To: <113659@nixpkgs.nixlore.dev>
References: <113659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113659#issuecomment-800675113
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was backported in 5b37a362d6189acecf51cf27e97689bbf808085a 1b817a0fe7a816565d74e2942e23d6ce2dc8fcab 999d196756eb5d7648f17f98a1ab5546206a8bab.

319940b21c32369a10f2b9fd37113b0daef89890 doesn't need a backport, as CVE-2021-3177 doesn't apply to our python3 versions anymore.
