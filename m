From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] smesh, pythonPackages.{pythonocc-core,cadquery}: Fix building on darwin
Date: Mon, 28 Dec 2020 20:11:38 +0000
Message-ID: <107806.c751849571@nixpkgs.nixlore.dev>
In-Reply-To: <107806@nixpkgs.nixlore.dev>
References: <107806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107806#issuecomment-751849571
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the pytest error is becuase pytest>=6 doesn't allow for multi-line expressions to be passed to `-k`. The related package should be converted to using `pytestCheckHook` which is compatible with pytest6
