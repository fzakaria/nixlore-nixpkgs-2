From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jansson: enable shared library installation
Date: Fri, 17 Jun 2022 02:11:18 +0000
Message-ID: <177063.c1158399216@nixpkgs.nixlore.dev>
In-Reply-To: <177063@nixpkgs.nixlore.dev>
References: <177063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177063#issuecomment-1158399216
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported it because it's mostly an expression rewrite, which would help automatizing backports with labels. 
I've checked the changes and it didn't contain any breaking change, except for this missing cmakeflag.
