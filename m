From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Thu, 16 Feb 2023 22:54:25 +0000
Message-ID: <215614.c1433847084@nixpkgs.nixlore.dev>
In-Reply-To: <215614@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#issuecomment-1433847084
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at the moment, fastai is not able to build, because spacy-loggers uses wandb. and wandb direct dep boken version is reveted recently, which causes wandb hardcoded value no longer to be valid. to fix that someone just need to set BOKEN_CD_VERSION= version of the boken currently being used.
