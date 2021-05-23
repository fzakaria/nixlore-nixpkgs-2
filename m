From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bintray/JCenter are going offline on 1st of May
Date: Sun, 23 May 2021 11:45:13 +0000
Message-ID: <111896.c846549578@nixpkgs.nixlore.dev>
In-Reply-To: <111896@nixpkgs.nixlore.dev>
References: <111896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111896#issuecomment-846549578
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All dead now:

```
$ git grep bintray.com
pkgs/applications/editors/eclipse/plugins.nix:      url = "http://dl.bintray.com/iloveeclipse/plugins/de.loskutov.BytecodeOutline_${version}.jar";
pkgs/applications/graphics/ipe/default.nix:    url = "https://dl.bintray.com/otfried/generic/ipe/7.2/${pname}-${version}-src.tar.gz";
pkgs/applications/networking/instant-messengers/signald/default.nix:    url = "https://dl.bintray.com/mfuerstenau/maven/gradle/plugin/de/fuerstenau/BuildConfigPlugin/1.1.8/BuildConfigPlugin-1.1.8.jar";
pkgs/development/compilers/jetbrains-jdk/default.nix:    homepage = "https://bintray.com/jetbrains/intellij-jdk/";
pkgs/development/interpreters/groovy/default.nix:    url = "http://dl.bintray.com/groovy/maven/apache-groovy-binary-${version}.zip";
pkgs/development/libraries/boost/1.71.nix:      "https://dl.bintray.com/boostorg/release/1.71.0/source/boost_1_71_0.tar.bz2"
pkgs/development/libraries/boost/1.72.nix:      "https://dl.bintray.com/boostorg/release/1.72.0/source/boost_1_72_0.tar.bz2"
pkgs/development/libraries/boost/1.73.nix:      "https://dl.bintray.com/boostorg/release/1.73.0/source/boost_1_73_0.tar.bz2"
pkgs/development/libraries/boost/1.74.nix:      "https://dl.bintray.com/boostorg/release/1.74.0/source/boost_1_74_0.tar.bz2"
pkgs/development/libraries/boost/1.75.nix:      "https://dl.bintray.com/boostorg/release/1.75.0/source/boost_1_75_0.tar.bz2"
pkgs/development/libraries/libnfc/default.nix:    url = "http://dl.bintray.com/nfc-tools/sources/libnfc-1.7.1.tar.bz2";
pkgs/development/tools/jbake/default.nix:    url = "https://dl.bintray.com/jbake/binary/${pname}-${version}-bin.zip";
pkgs/tools/typesetting/asciidoctorj/default.nix:    url = "http://dl.bintray.com/asciidoctor/maven/org/asciidoctor/${pname}/${version}/${pname}-${version}-bin.zip";
```
