From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Sun, 14 Mar 2021 14:20:00 +0000
Message-ID: <115368.c798915956@nixpkgs.nixlore.dev>
In-Reply-To: <115368@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#issuecomment-798915956
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got corrosion to build. I did not get the tests to run though. Maybe someone with more CMake experience can help? cc @lheckemann @jonringer @lukegb 

When trying to build angelfish with it, it can't find `corrosion-generator`. I think that's https://github.com/AndrewGaspar/corrosion/issues/84.
