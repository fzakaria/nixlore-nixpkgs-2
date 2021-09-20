From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lego: OVH DNS-01 is broken for subdomain certification
Date: Mon, 20 Sep 2021 04:35:41 +0000
Message-ID: <138385.c922632752@nixpkgs.nixlore.dev>
In-Reply-To: <138385@nixpkgs.nixlore.dev>
References: <138385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138385#issuecomment-922632752
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wasn't a package problem. Lego is using a SOA dns request. A local override prevents to request this kind of queris.
