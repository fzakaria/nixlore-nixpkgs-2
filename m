From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 1.0.0 -> 1.1.1
Date: Sun, 24 Jan 2021 00:42:44 +0000
Message-ID: <110201.c766250121@nixpkgs.nixlore.dev>
In-Reply-To: <110201@nixpkgs.nixlore.dev>
References: <110201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110201#issuecomment-766250121
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are not in a python package and cannot directly use python packages in inputs. You need to use `with python3Packages; [ cram ]` instead.

Interesting, thanks! I guess that applies to pytest as well? Let's see if the CI likes the new version.
