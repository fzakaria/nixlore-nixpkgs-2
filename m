From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Orbit
Date: Sun, 02 Aug 2020 14:12:30 +0000
Message-ID: <94555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94555
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
From the GitHub page:

> Orbit, the Open Runtime Binary Instrumentation Tool, is a standalone C/C++ profiler for Windows and Linux. Its main purpose is to help developers visualize the execution flow of a complex application.
>
> The key differentiator with many existing tools is that no alteration to the target process is necessary. Orbit does not require you to change a single line of code. It doesn't require you to recompile or even relaunch the application you want to profile. Everything is done seamlessly, right when you need it. It requires zero integration time and zero iteration time.
>
> Orbit combines sampling and dynamic instrumentation to optimize the profiling workflow. Sampling can quickly identify interesting functions to instrument. Dynamic instrumentation results in exact function entry and exit information which is presented in the form of per-thread hierarchical call graphs. Scheduling events are also shown to visualize when a thread was running and on what core.

It doesn't seem to be present in any other repos at the time of writing: <https://repology.org/projects/?search=orbit>.
I gave packaging it a try, but since it uses conan as a package manager, which doesn't seem to be used anywhere in nixpkgs yet, it was more tricky than your typical cmake app.

**Metadata**

* homepage URL: https://orbitprofiler.com
* source URL: https://github.com/google/orbit
* license: [BSD2](https://github.com/google/orbit/blob/master/LICENSE)
* platforms: Main focus is on Linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94555
