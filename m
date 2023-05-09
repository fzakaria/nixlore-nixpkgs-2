From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildDotnetModule` with `ReadyToRun` restricts the derivation to a single platform
Date: Tue, 09 May 2023 14:00:22 +0000
Message-ID: <230848.c1540184682@nixpkgs.nixlore.dev>
In-Reply-To: <230848@nixpkgs.nixlore.dev>
References: <230848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230848#issuecomment-1540184682
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarification. It looks like `dotnet restore` picks the corssgen2 nuget based on the platform, not the passed runtime variable. I'll inwestigate if there's a way to override that behaviour.
