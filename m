From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 7.76.1 -> 7.77.0
Date: Sat, 17 Jul 2021 18:57:33 +0000
Message-ID: <124502.c881944444@nixpkgs.nixlore.dev>
In-Reply-To: <124502@nixpkgs.nixlore.dev>
References: <124502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124502#issuecomment-881944444
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know... this feels like curl on all platform would get blocked due to this issue.  What about... NAT64 not working on darwin in curl?  (like so far, presumably)  [That commit](https://github.com/curl/curl/commit/31f631a142d855f06924) isn't so complex, so e.g. simply revert it for darwin?  (maybe just during bootstrapping)  I mean, _until_ someone implements some better solution like discussed above, but who knows how long that might take.
