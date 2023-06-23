From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer: 2.5.2 -> 2.6.0
Date: Fri, 23 Jun 2023 16:44:59 +0000
Message-ID: <238921.c1604538527@nixpkgs.nixlore.dev>
In-Reply-To: <238921@nixpkgs.nixlore.dev>
References: <238921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238921#issuecomment-1604538527
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When starting `prusa-slicer`, I get a lot of failed assertions along the lines of this one:
![image](https://github.com/NixOS/nixpkgs/assets/11077553/6a3ccc89-7853-406d-b951-060326bf305a)
From what I can tell, these assertions are all GUI related. Not sure how this is related to packaging.

Aside from this, the slicer appears to work (though I've only tested it with a simple model).
