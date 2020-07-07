From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: 2.2.3 -> 2.2.4
Date: Tue, 07 Jul 2020 09:19:56 +0000
Message-ID: <92482.c654718926@nixpkgs.nixlore.dev>
In-Reply-To: <92482@nixpkgs.nixlore.dev>
References: <92482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92482#issuecomment-654718926
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to comments in this commit https://github.com/mixxxdj/mixxx/pull/2040/commits/9986605a5d3e073dcce5ca320a88a849abfe9094 the build system will use the internal copy if the system-wide libshout has higher version than 2.4.1. That means it does not make sense to try to use the system-wide 2.4.3 version, because it won't be used anyway.

Otherwise ACK.
