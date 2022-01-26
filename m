From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] testers.testGraphical: add
Date: Wed, 26 Jan 2022 00:13:03 +0000
Message-ID: <156613.r862997883@nixpkgs.nixlore.dev>
In-Reply-To: <156613@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613#pullrequestreview-862997883
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome!

I wonder if this could be done with an Xvfb. `runInLinuxVM` may (or may not) be an option too; has only ~1s startup overhead, but still requires KVM. You've probably thought of this already and I won't demand this or anything.

What's the story for debugging these? (Clearly I haven't debugged graphical VM tests before.)

We should have a little documentation for this in the manual. I don't think I care where exactly in the manual because I've made #156785 a separate thing.
