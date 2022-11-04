From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: fix undefined reference to 'crypt'
Date: Fri, 04 Nov 2022 16:19:23 +0000
Message-ID: <199440.c1303829113@nixpkgs.nixlore.dev>
In-Reply-To: <199440@nixpkgs.nixlore.dev>
References: <199440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199440#issuecomment-1303829113
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should probably go into buildInputs, given the fact that it is linked and needs to be available at runtime.

@mweinelt Good catch, looking at this closer its clear I've had a mixup between `buildInputs` and `nativeBuildInputs` for a bit now, only a few of the existing `nativeBuildInputs` were correct. I've rectified this with 1ad8079
