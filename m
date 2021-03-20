From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] gitlab: 13.6.7 -> 13.8.6
Date: Sat, 20 Mar 2021 10:07:38 +0000
Message-ID: <116802.c803283564@nixpkgs.nixlore.dev>
In-Reply-To: <116802@nixpkgs.nixlore.dev>
References: <116802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116802#issuecomment-803283564
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the nokogiri commit to only apply the changes to nokogiri >= 1.11 in order to prevent the mass-rebuilds (which happen because asciidoctor depends on it btw).
