From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjpeg_turbo fails to build on darwin (blocking staging-next)
Date: Fri, 04 Dec 2020 12:08:22 +0000
Message-ID: <105854.c738749118@nixpkgs.nixlore.dev>
In-Reply-To: <105854@nixpkgs.nixlore.dev>
References: <105854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105854#issuecomment-738749118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I build ``libjpeg_turbo`` on darwin with and without 90f0afc879ba72274ce3f8b032fbf9439555eb64 and both fails. The issue mweinelt linked sounds more likely.

I am doing another build where I reverted 31dfbca2d728e6dccd7c6293e36964e62c0ca8de which will take a while to finish.
