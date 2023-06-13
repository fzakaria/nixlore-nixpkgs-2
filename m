From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: unity account signup fails when firewall is enabled
Date: Tue, 13 Jun 2023 21:12:16 +0000
Message-ID: <223127.c1590033996@nixpkgs.nixlore.dev>
In-Reply-To: <223127@nixpkgs.nixlore.dev>
References: <223127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223127#issuecomment-1590033996
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh good point… Thanks a lot. Then it might be worth adding a note when starting the program saying that login is tricky when the program is not installed globally.

Btw, sorry to hijack here, but when I start my project, I get an error:
```
An error occurred while resolving packages:
  Project has invalid dependencies:
    com.unity.render-pipelines.universal: Package [com.unity.render-pipelines.universal@14.0.8] cannot be found
    com.unity.shadergraph: Package [com.unity.shadergraph@14.0.8] cannot be found
  Package com.unity.render-pipelines.universal@14.0.8 has invalid dependencies or related test packages:
    com.unity.render-pipelines.core (dependency): Resolved version [13.1.8] does not satisfy requested version [14.0.8]
  Package com.unity.shadergraph@14.0.8 has invalid dependencies or related test packages:
    com.unity.render-pipelines.core (dependency): Resolved version [13.1.8] does not satisfy requested version [14.0.8]
```
Is is a stupid mistake I made, a known issue, or should I fill a new issue?

**EDIT** Actually, I got this error after upgrading and downgrading the version of unity. But if I restart from a clean state, and/or create a new project (tested with version 2020.3.15f2, I’m trying to upgrade), then the project goes into safe mode and I get two empty errors:

![image](https://github.com/NixOS/nixpkgs/assets/2164118/f7b5de3b-6abe-432e-8804-c213fd3ad09f)
  
**EDIT2** With 2022.3.1f1 I can create new projects… let’s try to upgrade the version of my initial project.
