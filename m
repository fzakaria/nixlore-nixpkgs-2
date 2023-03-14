From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] amend! python310Packages.pecan: Disable with sqlalchemy 2.0
Date: Tue, 14 Mar 2023 18:39:27 +0000
Message-ID: <221200.patch.836b3b0049a9@nixpkgs.nixlore.dev>
In-Reply-To: <221200@nixpkgs.nixlore.dev>
References: <221200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221200/commits/836b3b0049a95c5f3453189226c7746104339b44
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310Packages.pecan: Disable with sqlalchemy 2.0 conditionally

Upstream pins sqlalchemy>1.4 for the test suite, but it does indeed fail
with 2.0, so exclude those tests, when the test environment uses 2.0.
