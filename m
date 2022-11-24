From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miopen: init at 2.18.0-5.3.3
Date: Thu, 24 Nov 2022 12:03:27 +0000
Message-ID: <202476.c1326357465@nixpkgs.nixlore.dev>
In-Reply-To: <202476@nixpkgs.nixlore.dev>
References: <202476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202476#issuecomment-1326357465
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, miopen should be the base and just toggle ``useOpenCL`` for -hip and -opencl.
