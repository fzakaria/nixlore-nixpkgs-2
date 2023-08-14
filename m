From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.307.1 -> 2.308.0
Date: Mon, 14 Aug 2023 14:22:25 +0000
Message-ID: <249103.c1677416663@nixpkgs.nixlore.dev>
In-Reply-To: <249103@nixpkgs.nixlore.dev>
References: <249103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249103#issuecomment-1677416663
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux:

```
Failed GitHub.Runner.Common.Tests.Worker.StepHostL0.DetermineNode20RuntimeVersionInAlpineContainerAsync [6 ms]
  Error Message:
   System.NotSupportedException : JavaScript Actions in Alpine containers are only supported on x64 Linux runners. Detected Linux Arm64
  Stack Trace:
     at GitHub.Runner.Worker.Handlers.ContainerStepHost.CheckPlatformForAlpineContainer(IExecutionContext executionContext, String preferredVersion) in /build/src/src/Runner.Worker/Handlers/StepHost.cs:line 273
   at GitHub.Runner.Worker.Handlers.ContainerStepHost.DetermineNodeRuntimeVersion(IExecutionContext executionContext, String preferredVersion)
   at GitHub.Runner.Common.Tests.Worker.StepHostL0.DetermineNode20RuntimeVersionInAlpineContainerAsync() in /build/src/src/Test/L0/Worker/StepHostL0.cs:line 105
--- End of stack trace from previous location ---
```
