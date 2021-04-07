From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: use override before overridePythonAttrs
Date: Wed, 07 Apr 2021 11:19:59 +0000
Message-ID: <118719.c814829316@nixpkgs.nixlore.dev>
In-Reply-To: <118719@nixpkgs.nixlore.dev>
References: <118719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118719#issuecomment-814829316
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the user has to know, that they have to use overrideAttrs with doInstallCheck = false instead of overridePythonAttrs with doCheck = false.

Known issue. See https://github.com/NixOS/rfcs/pull/67#issuecomment-748060464 so overrides are sent to the correct function. `doCheck = doInstallCheck` is separate and a legacy issue.
