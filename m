From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Thu, 07 Mar 2024 23:16:42 +0000
Message-ID: <241989.c1984764034@nixpkgs.nixlore.dev>
In-Reply-To: <241989@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#issuecomment-1984764034
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, it's stable. It is being used in https://github.com/DISTRHO/DPF and there have only been 4 commits to the file since it was added ([the file is here](https://github.com/DISTRHO/DPF/blob/1504e7d327bfe0eac6a889cecd199c963d35532f/distrho/src/xaymar-vst2/vst.h)). It would be nice if maybe we could replace the vst2sdk here (or in bespoke) with this, although I'm not sure if we should because that seems like deviating pretty far from the original software.
cc @falkTX
