From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcc: 0.24.0 -> 0.25.0; bpftrace: 0.15.0 -> 0.16.0
Date: Wed, 05 Oct 2022 07:25:24 +0000
Message-ID: <189078.c1268052684@nixpkgs.nixlore.dev>
In-Reply-To: <189078@nixpkgs.nixlore.dev>
References: <189078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189078#issuecomment-1268052684
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to also use libbpf_1 ; didn't retest but iirc I tested back then and it should be ok.

the gobpf issue hasn't moved in over a month though with no comment from the maintainer (schu) at all, and no new commits for over a year.
I'm not sure what we can do at this point, I'd rather not duplicate the bcc package as well... So I guess this PR is going to stay on hold for an indefinite amount of time :(
