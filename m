From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv{3,4}: move cudatoolkit to propagatedBuildInputs
Date: Tue, 02 Nov 2021 04:37:37 +0000
Message-ID: <144157.c957096143@nixpkgs.nixlore.dev>
In-Reply-To: <144157@nixpkgs.nixlore.dev>
References: <144157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144157#issuecomment-957096143
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, cudatoolkit should be a propagatedNativeBuildInput since it runs on the build platform. In any case, this is a clear improvement.
