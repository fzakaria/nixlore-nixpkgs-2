From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Wed, 03 Jan 2024 14:35:59 +0000
Message-ID: <190129.c1875470860@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1875470860
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER funny you mention it, I've been working on that for the last week or so.  I actually forgot the branch was tied to this PR, and I've probably pushed to it 100 times or so.

I have it building the sdk with `dotnetCorePackages.sdk`, and fetching deps with `dotnetCorePacakges.sdk.fetch-deps`.

It bootstraps with the binary version of 8.0.100 (stage0), and can built itself (stage1) with the output, without fetching any packages from nuget.

Feel free to take a look.  I'll update the description soon, with any TODOs I still have.
