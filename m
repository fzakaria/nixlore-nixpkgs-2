From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Tue, 05 Apr 2022 22:19:24 +0000
Message-ID: <167250.c1089436770@nixpkgs.nixlore.dev>
In-Reply-To: <167250@nixpkgs.nixlore.dev>
References: <167250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250#issuecomment-1089436770
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wrong about cudnn 8.3.2 officially supporting cuda 11.6 (although de facto it does), so I'm instead updating to 11.5: it's support both by current cudnn and by the newly merged pytorch
