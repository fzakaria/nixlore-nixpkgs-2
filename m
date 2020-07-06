From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.52.1 -> 3.54
Date: Mon, 06 Jul 2020 14:07:37 +0000
Message-ID: <91746.c654261530@nixpkgs.nixlore.dev>
In-Reply-To: <91746@nixpkgs.nixlore.dev>
References: <91746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91746#issuecomment-654261530
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tested 3.53.1, the current LTS release, but 68esr (which is still supported for at least one release, I think?) doesn't compile with that, either.
So what are the options here? Duplicate NSS? Drop 68esr before upstream does? If you're running master/unstable you're probably not running a firefox ESR and it'll have to be dropped by 20.09 anyways.
