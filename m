From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [20.09] Build some KDE Applications with Qt 5.15
Date: Thu, 01 Oct 2020 11:49:45 +0000
Message-ID: <98657.c702080746@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657#issuecomment-702080746
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does KDE require multiple versions of Qt? I noticed after rebuilding my system on 20.09 that I now have *three* different versions of Qt in the system closure, which IMHO is not really an acceptable amount of bloat. Surely upstream KDE is supposed to build against a single version of Qt?
