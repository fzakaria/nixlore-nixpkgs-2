From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyside2: make qtwebengine optional
Date: Tue, 22 Mar 2022 09:41:25 +0000
Message-ID: <165042.r916935841@nixpkgs.nixlore.dev>
In-Reply-To: <165042@nixpkgs.nixlore.dev>
References: <165042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165042#pullrequestreview-916935841
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The rule of thumb in Nixpkgs is to split a package instead of building variants. If I am correct, just moving the *.so into a separate output and exposing it as a package would be sufficient.
