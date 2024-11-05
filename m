From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need help packaging a maven application that uses local resources in pom.xml
Date: Tue, 05 Nov 2024 00:50:19 +0000
Message-ID: <256728.c2455997424@nixpkgs.nixlore.dev>
In-Reply-To: <256728@nixpkgs.nixlore.dev>
References: <256728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256728#issuecomment-2455997424
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like upstream might be doing something nonstandard. Documentation recommends doing this (but it's deprecated, but that deprecation is apparently also controversial): https://maven.apache.org/guides/introduction/introduction-to-dependency-mechanism.html#System_Dependencies

A patch may or may not be the best approach here. Upstream could also consider pulling from Jitpack for the Kabeja dependency: https://github.com/fuzziness/kabeja/issues/1

Another workaround might work: https://stackoverflow.com/questions/4955635/how-to-add-local-jar-files-to-a-maven-project#22300875
