From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc12: 12.2.0 -> 12.3.0
Date: Tue, 13 Jun 2023 11:22:21 +0000
Message-ID: <232075.c1589104334@nixpkgs.nixlore.dev>
In-Reply-To: <232075@nixpkgs.nixlore.dev>
References: <232075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232075#issuecomment-1589104334
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's likely caused by [f3995ce](https://github.com/NixOS/nixpkgs/commit/f3995cee01fad5aeb5b67de8426a7a0321c74ebf) where `.NOTPARALLEL: foo`

Yeah, I think #229898 is the culprit.  But I don't think the problem is limited to when the bootstrap-files are used.  https://github.com/NixOS/nixpkgs/pull/229898#issuecomment-1589102751
