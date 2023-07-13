From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Thu, 13 Jul 2023 21:34:15 +0000
Message-ID: <105910.c1634950988@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-1634950988
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a clue what people could be interested in from the specialisations in this overview - As a first step I just went with their names for each generation for now, but maybe that is not useful in real world scenarios... Who has an idea how to provide the most value?
```
Generation  Build-date               NixOS version           Kernel  Configuration Revision                    Specialisations
31          Thu 2023-07-13 23:18:21  23.11.20230713.f53f3fd  6.4.3   dirty                                     *                  (current)
30          Thu 2023-07-13 21:31:07  23.11.20230713.f6ecfeb  6.4.3   dirty                                     plasma
29          Thu 2023-07-13 14:16:13  23.11.20230713.f6ecfeb  6.4.3   a97084a553fe221d943911e0850c163c985534fe  *
```


On a different note: the `(current)` at the end of the line of the table is a bit out of view - what do you think of including it in he generation column like
```
Generation     Build-date               NixOS version           Kernel  Configuration Revision  Specialisations
31  (current)  Thu 2023-07-13 23:18:21  23.11.20230713.f53f3fd  6.4.3   dirty                   *
```
?
