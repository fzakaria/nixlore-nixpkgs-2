From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual/writing-nixos-tests: document how to disable Black silently
Date: Thu, 11 Mar 2021 13:00:59 +0000
Message-ID: <115879.c796718928@nixpkgs.nixlore.dev>
In-Reply-To: <115879@nixpkgs.nixlore.dev>
References: <115879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115879#issuecomment-796718928
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually think this is fine to use in nixpkgs if you have e.g. `foo.succeed("${something-that-evaluates-to-a-store-path}")` that would be short enough for one line or did I miss some recent discussion?
