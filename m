From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Fri, 28 Feb 2025 01:33:51 +0000
Message-ID: <124963.c2689499543@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-2689499543
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has anyone managed to write a flake you can through in an engine directory to build the engine?

I don't know how helpful this is, but I have mainly been messing around with binary builds of the engine with a custom developer shell, and I had to modify some of the bash scripts (mainly the Setup.sh, and the files in ``Engine/Build/BatchFiles/Linux/``) to use ``#!/usr/bin/env bash`` instead of ``#!/bin/bash``.

I recently submitted a pull request to the Unreal Engine GitHub to hopefully adjust this, so it will work better on NixOS.
