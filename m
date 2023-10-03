From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aliases: cleanup throws from before 2023-01-01
Date: Tue, 03 Oct 2023 22:05:27 +0000
Message-ID: <258462.c1745799766@nixpkgs.nixlore.dev>
In-Reply-To: <258462@nixpkgs.nixlore.dev>
References: <258462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258462#issuecomment-1745799766
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conflict
```
diff --cc pkgs/top-level/aliases.nix
index 608e7f5b29a4,0f3375d22d7a..000000000000
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@@ -77,56 -65,16 +65,36 @@@ mapAliases (
    alsaPlugins = alsa-plugins; # Added 2021-06-10
    alsaTools = alsa-tools; # Added 2021-06-10
    alsaUtils = alsa-utils; # Added 2021-06-10
-   amazon-glacier-cmd-interface = throw "amazon-glacier-cmd-interface has been removed due to it being unmaintained"; # Added 2020-10-30
-   aminal = throw "aminal was renamed to darktile"; # Added 2021-09-28
-   ammonite-repl = throw "'ammonite-repl' has been renamed to/replaced by 'ammonite'"; # Converted to throw 2022-02-22
-   amuleDaemon = throw "amuleDaemon was renamed to amule-daemon"; # Added 2022-02-11
-   amsn = throw "amsn has been removed due to being unmaintained"; # Added 2020-12-09
-   amuleGui = throw "amuleGui was renamed to amule-gui"; # Added 2022-02-11
    angelfish = libsForQt5.kdeGear.angelfish; # Added 2021-10-06
-   ansible_2_10 = throw "Ansible 2.10 went end of life in 2022/05 and has subsequently been dropped"; # Added 2022-03-30
-   ansible_2_11 = throw "Ansible 2.11 goes end of life in 2022/11 and can't be supported throughout the 22.05 release cycle"; # Added 2022-03-30
    ansible_2_12 = throw "Ansible 2.12 goes end of life in 2023/05 and can't be supported throughout the 23.05 release cycle"; # Added 2023-05-16
-   ansible_2_9 = throw "Ansible 2.9 went end of life in 2022/05 and has subsequently been dropped"; # Added 2022-03-30
-   animbar = throw "animbar has been removed, because it was unmaintained"; # Added 2022-05-26
-   antimicro = throw "antimicro has been removed as it was broken, see antimicrox instead"; # Added 2020-08-06
    antimicroX = antimicrox; # Added 2021-10-31
-   apple-music-electron = throw "'apple-music-electron' is end of life and has been removed, you can use 'cider' instead"; # Added 2022-10-02
-   appleseed = throw "appleseed has been removed, because it was unmaintained"; # Added 2022-05-26
-   arangodb_3_3 = throw "arangodb_3_3 went end of life and has been removed"; # Added 2022-10-08
-   arangodb_3_4 = throw "arangodb_3_4 went end of life and has been removed"; # Added 2022-10-08
-   arangodb_3_5 = throw "arangodb_3_5 went end of life and has been removed"; # Added 2022-10-08
-   ardour_5 = throw "ardour_5 has been removed. see https://github.com/NixOS/nixpkgs/issues/139549"; # Added 2021-09-28
-   arduino_core = throw "'arduino_core' has been renamed to/replaced by 'arduino-core'"; # Converted to throw 2022-02-22
-   arora = throw "arora has been removed"; # Added 2020-09-09
-   asciidocFull = throw "'asciidocFull' has been renamed to/replaced by 'asciidoc-full'"; # Converted to throw 2022-02-22
    aseprite-unfree = aseprite; # Added 2023-08-26
    asls = throw "asls has been removed: abandoned by upstream"; # Added 2023-03-16
-   asterisk_13 = throw "asterisk_13: Asterisk 13 is end of life and has been removed"; # Added 2022-04-06
-   asterisk_15 = throw "asterisk_15: Asterisk 15 is end of life and has been removed"; # Added 2020-10-07
    asterisk_16 = throw "asterisk_16: Asterisk 16 is end of life and has been removed"; # Added 2023-04-19
-   asterisk_17 = throw "asterisk_17: Asterisk 17 is end of life and has been removed"; # Added 2022-04-06
    asterisk_19 = throw "asterisk_19: Asterisk 19 is end of life and has been removed"; # Added 2023-04-19
++<<<<<<< HEAD
 +  at_spi2_atk = throw "'at_spi2_atk' has been renamed to/replaced by 'at-spi2-atk'"; # Converted to throw 2022-02-22
 +  at_spi2_core = throw "'at_spi2_core' has been renamed to/replaced by 'at-spi2-core'"; # Converted to throw 2022-02-22
 +  atom = throw "'atom' has been removed because discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
 +  atom-beta = throw "'atom-beta' has been removed because discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
 +  atomEnv = throw "'atomEnv' has been removed because 'atom' is discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
 +  atomPackages = throw "'atomPackages' has been removed because 'atom' is discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
 +  aucdtect = throw "aucdtect: Upstream no longer provides download urls"; # Added 2020-12-26
 +  audacity-gtk2 = throw "'audacity-gtk2' has been removed to/replaced by 'audacity'"; # Added 2022-10-09
 +  audacity-gtk3 = throw "'audacity-gtk3' has been removed to/replaced by 'audacity'"; # Added 2022-10-09
 +  automoc4 = throw "automoc4 has been removed from nixpkgs"; # Added 2022-05-30
++||||||| parent of 3dc9d4413ac9 (aliases: cleanup throws from before or at 2023-01-01)
++  at_spi2_atk = throw "'at_spi2_atk' has been renamed to/replaced by 'at-spi2-atk'"; # Converted to throw 2022-02-22
++  at_spi2_core = throw "'at_spi2_core' has been renamed to/replaced by 'at-spi2-core'"; # Converted to throw 2022-02-22
++  aucdtect = throw "aucdtect: Upstream no longer provides download urls"; # Added 2020-12-26
++  audacity-gtk2 = throw "'audacity-gtk2' has been removed to/replaced by 'audacity'"; # Added 2022-10-09
++  audacity-gtk3 = throw "'audacity-gtk3' has been removed to/replaced by 'audacity'"; # Added 2022-10-09
++  automoc4 = throw "automoc4 has been removed from nixpkgs"; # Added 2022-05-30
++=======
++>>>>>>> 3dc9d4413ac9 (aliases: cleanup throws from before or at 2023-01-01)
    avldrums-lv2 = x42-avldrums; # Added 2020-03-29
-   avogadro = throw "avogadro has been removed, because it depended on qt4"; # Added 2022-06-12
-   avxsynth = throw "avxsynth was removed because it was broken"; # Added 2021-05-18
    awesome-4-0 = awesome; # Added 2022-05-05
-   aws = throw "aws has been removed: abandoned by upstream. For the AWS CLI maintained by Amazon, see 'awscli' or 'awscli2'"; # Added 2022-09-21
-   awless = throw "awless has been dropped due to the lack of maintenance from upstream since 2018"; # Added 2022-05-30
    aws-okta = throw "aws-okta is on indefinite hiatus. See https://github.com/segmentio/aws-okta/issues/278"; # Added 2022-04-05;
-   axoloti = throw "axoloti has been removed: abandoned by upstream"; # Added 2022-05-13
-   azure-vhd-utils = throw "azure-vhd-utils has been dropped due to the lack of maintenance from upstream since 2018"; # Added 2022-06-03
-   azureus = throw "azureus is now known as vuze and the version in nixpkgs was really outdated"; # Added 2021-08-02
  
    ### B ###
```
Resolution
```
diff --cc pkgs/top-level/aliases.nix
index 608e7f5b29a4,0f3375d22d7a..000000000000
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@@ -77,56 -65,16 +65,20 @@@ mapAliases (
    alsaPlugins = alsa-plugins; # Added 2021-06-10
    alsaTools = alsa-tools; # Added 2021-06-10
    alsaUtils = alsa-utils; # Added 2021-06-10
-   amazon-glacier-cmd-interface = throw "amazon-glacier-cmd-interface has been removed due to it being unmaintained"; # Added 2020-10-30
-   aminal = throw "aminal was renamed to darktile"; # Added 2021-09-28
-   ammonite-repl = throw "'ammonite-repl' has been renamed to/replaced by 'ammonite'"; # Converted to throw 2022-02-22
-   amuleDaemon = throw "amuleDaemon was renamed to amule-daemon"; # Added 2022-02-11
-   amsn = throw "amsn has been removed due to being unmaintained"; # Added 2020-12-09
-   amuleGui = throw "amuleGui was renamed to amule-gui"; # Added 2022-02-11
    angelfish = libsForQt5.kdeGear.angelfish; # Added 2021-10-06
-   ansible_2_10 = throw "Ansible 2.10 went end of life in 2022/05 and has subsequently been dropped"; # Added 2022-03-30
-   ansible_2_11 = throw "Ansible 2.11 goes end of life in 2022/11 and can't be supported throughout the 22.05 release cycle"; # Added 2022-03-30
    ansible_2_12 = throw "Ansible 2.12 goes end of life in 2023/05 and can't be supported throughout the 23.05 release cycle"; # Added 2023-05-16
-   ansible_2_9 = throw "Ansible 2.9 went end of life in 2022/05 and has subsequently been dropped"; # Added 2022-03-30
-   animbar = throw "animbar has been removed, because it was unmaintained"; # Added 2022-05-26
-   antimicro = throw "antimicro has been removed as it was broken, see antimicrox instead"; # Added 2020-08-06
    antimicroX = antimicrox; # Added 2021-10-31
-   apple-music-electron = throw "'apple-music-electron' is end of life and has been removed, you can use 'cider' instead"; # Added 2022-10-02
-   appleseed = throw "appleseed has been removed, because it was unmaintained"; # Added 2022-05-26
-   arangodb_3_3 = throw "arangodb_3_3 went end of life and has been removed"; # Added 2022-10-08
-   arangodb_3_4 = throw "arangodb_3_4 went end of life and has been removed"; # Added 2022-10-08
-   arangodb_3_5 = throw "arangodb_3_5 went end of life and has been removed"; # Added 2022-10-08
-   ardour_5 = throw "ardour_5 has been removed. see https://github.com/NixOS/nixpkgs/issues/139549"; # Added 2021-09-28
-   arduino_core = throw "'arduino_core' has been renamed to/replaced by 'arduino-core'"; # Converted to throw 2022-02-22
-   arora = throw "arora has been removed"; # Added 2020-09-09
-   asciidocFull = throw "'asciidocFull' has been renamed to/replaced by 'asciidoc-full'"; # Converted to throw 2022-02-22
    aseprite-unfree = aseprite; # Added 2023-08-26
    asls = throw "asls has been removed: abandoned by upstream"; # Added 2023-03-16
-   asterisk_13 = throw "asterisk_13: Asterisk 13 is end of life and has been removed"; # Added 2022-04-06
-   asterisk_15 = throw "asterisk_15: Asterisk 15 is end of life and has been removed"; # Added 2020-10-07
    asterisk_16 = throw "asterisk_16: Asterisk 16 is end of life and has been removed"; # Added 2023-04-19
-   asterisk_17 = throw "asterisk_17: Asterisk 17 is end of life and has been removed"; # Added 2022-04-06
    asterisk_19 = throw "asterisk_19: Asterisk 19 is end of life and has been removed"; # Added 2023-04-19
-   at_spi2_atk = throw "'at_spi2_atk' has been renamed to/replaced by 'at-spi2-atk'"; # Converted to throw 2022-02-22
-   at_spi2_core = throw "'at_spi2_core' has been renamed to/replaced by 'at-spi2-core'"; # Converted to throw 2022-02-22
 +  atom = throw "'atom' has been removed because discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
 +  atom-beta = throw "'atom-beta' has been removed because discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
 +  atomEnv = throw "'atomEnv' has been removed because 'atom' is discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
 +  atomPackages = throw "'atomPackages' has been removed because 'atom' is discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
-   aucdtect = throw "aucdtect: Upstream no longer provides download urls"; # Added 2020-12-26
-   audacity-gtk2 = throw "'audacity-gtk2' has been removed to/replaced by 'audacity'"; # Added 2022-10-09
-   audacity-gtk3 = throw "'audacity-gtk3' has been removed to/replaced by 'audacity'"; # Added 2022-10-09
-   automoc4 = throw "automoc4 has been removed from nixpkgs"; # Added 2022-05-30
    avldrums-lv2 = x42-avldrums; # Added 2020-03-29
-   avogadro = throw "avogadro has been removed, because it depended on qt4"; # Added 2022-06-12
-   avxsynth = throw "avxsynth was removed because it was broken"; # Added 2021-05-18
    awesome-4-0 = awesome; # Added 2022-05-05
-   aws = throw "aws has been removed: abandoned by upstream. For the AWS CLI maintained by Amazon, see 'awscli' or 'awscli2'"; # Added 2022-09-21
-   awless = throw "awless has been dropped due to the lack of maintenance from upstream since 2018"; # Added 2022-05-30
    aws-okta = throw "aws-okta is on indefinite hiatus. See https://github.com/segmentio/aws-okta/issues/278"; # Added 2022-04-05;
-   axoloti = throw "axoloti has been removed: abandoned by upstream"; # Added 2022-05-13
-   azure-vhd-utils = throw "azure-vhd-utils has been dropped due to the lack of maintenance from upstream since 2018"; # Added 2022-06-03
-   azureus = throw "azureus is now known as vuze and the version in nixpkgs was really outdated"; # Added 2021-08-02
  
    ### B ###
```
