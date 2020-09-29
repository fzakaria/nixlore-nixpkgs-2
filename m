From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: add patch so include files can be found by dependent packages
Date: Tue, 29 Sep 2020 10:07:58 +0000
Message-ID: <94875.c700604472@nixpkgs.nixlore.dev>
In-Reply-To: <94875@nixpkgs.nixlore.dev>
References: <94875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94875#issuecomment-700604472
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/CGAL/cgal/issues/4915#issuecomment-700525866 we should simply set `CMAKE_INSTALL_PREFIX` to the empty string.
