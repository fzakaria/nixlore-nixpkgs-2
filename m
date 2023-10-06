From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Fri, 06 Oct 2023 08:56:24 +0000
Message-ID: <259224.r1661399774@nixpkgs.nixlore.dev>
In-Reply-To: <259224@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#pullrequestreview-1661399774
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, the package seem mostly fine. You're missing an entry in the `all-packages` file, so that it can be imported in nixpkgs.
The package builds correctly and the application seem to run. I don't have a configuration ready to test it thoroughly.
