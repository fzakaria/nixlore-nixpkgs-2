From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam/proton: missing icd files for nvidia
Date: Sat, 21 Aug 2021 18:10:59 +0000
Message-ID: <134556.c903154892@nixpkgs.nixlore.dev>
In-Reply-To: <134556@nixpkgs.nixlore.dev>
References: <134556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134556#issuecomment-903154892
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a complete duplicate, because the nvidia icd's only exist under `/run/opengl-driver/share/vulkan/icd.d`, so it's of no benefit that the mesa drivers are the ones that are listed
