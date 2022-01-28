From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector: 0.40.0 -> 0.43.1, opentelemetry-collector-contrib: init at 0.43.0
Date: Fri, 28 Jan 2022 01:33:12 +0000
Message-ID: <157001.r865614612@nixpkgs.nixlore.dev>
In-Reply-To: <157001@nixpkgs.nixlore.dev>
References: <157001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157001#pullrequestreview-865614612
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The fixed output derivation for the deps doesn't match between darwin and linux, I'm not sure if this is intended to happen because the dependencies might have os or architecture specific differences, or if they should have been stripped. Other than that it looks fine.
