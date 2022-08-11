From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable start gitea: Your database is for newer gitea
Date: Thu, 11 Aug 2022 15:38:49 +0000
Message-ID: <186078.c1212159126@nixpkgs.nixlore.dev>
In-Reply-To: <186078@nixpkgs.nixlore.dev>
References: <186078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186078#issuecomment-1212159126
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you are using Gitea 1.16.9 with a database that has been migrated to 1.17.0. You'll need to use 1.17.0 (which is the supported version from the Gitea project).
