From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: add cran mirrors
Date: Tue, 28 Mar 2023 01:11:36 +0000
Message-ID: <222993.c1486067918@nixpkgs.nixlore.dev>
In-Reply-To: <222993@nixpkgs.nixlore.dev>
References: <222993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222993#issuecomment-1486067918
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The naming is misleading as it's not an official CRAN mirror (see
https://cran.r-project.org/mirrors.html) and as it's not official it has
a different directory layout and so is not interchangeable.

There seems little advantage to refactoring posit out into a list of
mirrors at this point, as I am not aware of any posit snapshot mirrors
(hence my question).
