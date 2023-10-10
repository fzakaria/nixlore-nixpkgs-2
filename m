From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPluginsUpdater doesn't work outside nixpkgs
Date: Tue, 10 Oct 2023 14:33:38 +0000
Message-ID: <260227.c1755555737@nixpkgs.nixlore.dev>
In-Reply-To: <260227@nixpkgs.nixlore.dev>
References: <260227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260227#issuecomment-1755555737
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what if you set `--nixpkgs ~/nixpkgs` ? The program is supposed to be indenpendant of nixpkgs so once it is in `/tmp/my-plugins` it's normal it can't find some files.

NB: it you wanna review https://github.com/NixOS/nixpkgs/pull/260096
