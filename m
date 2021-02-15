From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gradle: Allow to specify additional JDKs as Toolchains
Date: Mon, 15 Feb 2021 15:51:45 +0000
Message-ID: <113208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113208
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gradle 6.7 [introduced the concept of Toolchains](https://blog.gradle.org/java-toolchains).

I think it would be a good idea to parameterize `gradleGen` adding another argument that takes a list of JDKs that should be registered as toolchains, by adding their paths to [`org.gradle.java.installations.paths`](https://docs.gradle.org/6.8/userguide/toolchains.html#sec:custom_loc) (via an environment variable for the wrapper).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113208
