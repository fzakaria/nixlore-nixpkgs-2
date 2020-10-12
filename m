From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.print-manager: add qtquickcontrols2
Date: Mon, 12 Oct 2020 10:30:31 +0000
Message-ID: <100236.c707035606@nixpkgs.nixlore.dev>
In-Reply-To: <100236@nixpkgs.nixlore.dev>
References: <100236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100236#issuecomment-707035606
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't fix the issue because it's a problem at runtime. It's also not appropriate because `print-manager` doesn't have a direct dependency on `qtquickcontrols2`. The dependency is through `plasma-framework`; the problem lies there.
