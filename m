From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The sources of `nmigen` packages are a fork of the original nmigen by m-labs
Date: Thu, 30 Sep 2021 08:54:41 +0000
Message-ID: <140015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140015
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I explored a few days ago projects developed by https://m-labs.hk and I noticed Nixpkgs' has a few package named with `nmigen` all sourced from [nmigen](https://github.com/nmigen/), while there's a project by m-labs under the domain [m-labs](https://github.com/m-labs). I asked a [question in their forums](https://forum.m-labs.hk/d/295-who-is-developing-nmigen) and I got a private reply from an m-labs employee. Part of this chat is quoted here:

```
the nmigen/nmigen fork was started by a former M-Labs employee, in
violation of trademark law and just basic respect. It ought to be renamed.

There are a number of technical and community issues with the fork and
we (M-Labs) are developing a private version of nmigen (nmigen2) to
address those problems and actually have a good Python HDL for our
projects such as ARTIQ. (Currently they are using the ancestor Migen)
```

And later he wrote:

```
> Do you think NixOS should mention in some way inside that expression
> that this is an unauthorized fork?

NixOS should remove that package.

> I noticed you responded to my
> question online privately, is this a sensitive issue?

The nmigen fork community likes to engage in mobbing, bullying and
slander, and while I can easily ban them from the M-Labs forum I'd
rather simply avoid the hassle.
```

I don't know if we should remove the package, but it'd be nice if it was a bit more clear when one does a `nix search` that the `nmigen` package is a fork. What do you think @emilazy ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140015
