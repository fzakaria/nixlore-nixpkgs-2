From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Documentation improvements for the CMake infrastructure
Date: Thu, 02 Jun 2022 11:55:52 +0000
Message-ID: <147119.r993402882@nixpkgs.nixlore.dev>
In-Reply-To: <147119@nixpkgs.nixlore.dev>
References: <147119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147119#pullrequestreview-993402882
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stdenv changes look good but they are independent of the CMake docs changes so it would be better for them to be split out. Then the CMake docs could be merged to master (which gets periodically merged to staging), reducing the chance of a merge conflict if someone edits the section on master.
