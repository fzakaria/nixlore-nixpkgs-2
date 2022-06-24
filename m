From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update cli11 and micromamba
Date: Fri, 24 Jun 2022 15:50:52 +0000
Message-ID: <178807.c1165704894@nixpkgs.nixlore.dev>
In-Reply-To: <178807@nixpkgs.nixlore.dev>
References: <178807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178807#issuecomment-1165704894
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that `catch2` is needed to build the tests. If it is not found, it is being downloaded during the build. I suppose it built on MacOS due to a lack of build isolation?
