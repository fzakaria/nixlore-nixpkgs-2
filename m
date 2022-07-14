From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Eval fixes for cross-compilation
Date: Thu, 14 Jul 2022 22:04:22 +0000
Message-ID: <181497.r1039538365@nixpkgs.nixlore.dev>
In-Reply-To: <181497@nixpkgs.nixlore.dev>
References: <181497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181497#pullrequestreview-1039538365
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```zsh
mbazg40bpcmixjin0x2jxynnd4kram9q-azure-functions-core-tools-3.0.3785/bin ./func
Process terminated. Couldn't find a valid ICU package installed on the system. Set the configuration flag System.Globalization.Invariant to true if you want to run with no globalization support.
   at System.Environment.FailFast(System.String)
   at System.Globalization.GlobalizationMode.GetGlobalizationInvariantMode()
   at System.Globalization.GlobalizationMode..cctor()
   at System.Globalization.CultureData.CreateCultureWithInvariantData()
   at System.Globalization.CultureData.get_Invariant()
   at System.Globalization.CultureInfo..cctor()
   at System.StringComparer..cctor()
   at System.StringComparer.get_OrdinalIgnoreCase()
   at Azure.Functions.Cli.Program.SetCoreToolsEnvironmentVariables(System.String[])
   at Azure.Functions.Cli.Program.Main(System.String[])
[1]    95172 abort (core dumped)  ./func
```
Looks like ive got some other things to fix in this derivation 😞
