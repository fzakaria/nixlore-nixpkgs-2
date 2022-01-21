From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: Add routes from interfaces to [Route] section of .network file
Date: Fri, 21 Jan 2022 17:33:47 +0000
Message-ID: <144590.c1018719843@nixpkgs.nixlore.dev>
In-Reply-To: <144590@nixpkgs.nixlore.dev>
References: <144590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144590#issuecomment-1018719843
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, that sounds right to me and passes the tests. You can implement it as `genericNetwork id` (is that argument really useful btw?)
