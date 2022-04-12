From: "ningfei" <ningfei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Tue, 12 Apr 2022 19:44:55 +0000
Message-ID: <165477.c1097144977@nixpkgs.nixlore.dev>
In-Reply-To: <165477@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#issuecomment-1097144977
X-GitHub-Login: ningfei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for the late reply! For Cloudflare zlib, the branch name might be misleading. It does support other architectures, as long as it is 64bit if I remember correctly. Not all ARM related optimizations were included, but we can for sure consider add more. As for yaml-cpp and OpenJPEG, you can use the libraries shipped by NixOS. There used to be compatibility issue for OpenJPEG. But as I just tested, at least the compilation worked for system libopenjp2 v2.3. The only small downside is that static linking won't work if you link against system libopenjp2.
