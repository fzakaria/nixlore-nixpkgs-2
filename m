From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ConTeXt LMTX
Date: Fri, 24 Mar 2023 21:54:10 +0000
Message-ID: <222851.c1483467302@nixpkgs.nixlore.dev>
In-Reply-To: <222851@nixpkgs.nixlore.dev>
References: <222851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222851#issuecomment-1483467302
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When packaging this, there probably also should be an easy way to add external packages (primarily from texlive). For example, tikz can absolutely be used with ConTeXT, but is not contained in the ConTeXt distribution. Upcoming changes to texlive (#218331) should be kept in mind to avoid making things more difficult.
