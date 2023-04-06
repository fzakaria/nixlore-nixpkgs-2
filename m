From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] vim: 9.0.1403 -> 9.0.1441
Date: Thu, 06 Apr 2023 10:57:47 +0000
Message-ID: <224962.c1498880847@nixpkgs.nixlore.dev>
In-Reply-To: <224962@nixpkgs.nixlore.dev>
References: <224962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224962#issuecomment-1498880847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofBorg log indicates that the error is in install phase.  Was it also in your case?

That would point to doing `enableParallelInstalling = false;`
We might squeeze it into current `staging-next` or not, e.g. based on how much it fails on Hydra or preemptively now.
