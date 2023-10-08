From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for Darwin stdenv LLVM update
Date: Sun, 08 Oct 2023 08:30:49 +0000
Message-ID: <234710.c1751961605@nixpkgs.nixlore.dev>
In-Reply-To: <234710@nixpkgs.nixlore.dev>
References: <234710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234710#issuecomment-1751961605
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full report at https://gist.github.com/tobim/5ce3c6d6f49f29ac43b3ad76b96bd1e4.

## Problematic dependencies

<table>
<tr>
<th>name</th><th>count</th>
</tr>
<tr>
<td>
x86_64-darwin `luajit2.1-mpack-1.0.9-0`
</td>
<td>3209</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-pybind11-2.11.1`
</td>
<td>1750</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-pybind11-2.11.1`
</td>
<td>1645</td>
</tr>
<tr>
<td>
x86_64-darwin `nodejs-18.17.1`
</td>
<td>691</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-ruamel-yaml-clib-0.2.7`
</td>
<td>679</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-ruamel-yaml-clib-0.2.7`
</td>
<td>491</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.38.0-IO-Tty-1.15`
</td>
<td>463</td>
</tr>
<tr>
<td>
x86_64-darwin `guile-2.2.7`
</td>
<td>426</td>
</tr>
<tr>
<td>
x86_64-darwin `grpc-1.57.0`
</td>
<td>407</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.36.1-IO-Tty-1.15`
</td>
<td>403</td>
</tr>
<tr>
<td>
x86_64-darwin `llvm-16.0.6`
</td>
<td>333</td>
</tr>
<tr>
<td>
x86_64-darwin `gtk+-2.24.33`
</td>
<td>277</td>
</tr>
<tr>
<td>
x86_64-darwin `mariadb-connector-odbc-3.1.14`
</td>
<td>225</td>
</tr>
<tr>
<td>
x86_64-darwin `postgresql-14.9`
</td>
<td>214</td>
</tr>
<tr>
<td>
x86_64-darwin `libmodplug-0.8.9.0`
</td>
<td>169</td>
</tr>
<tr>
<td>
x86_64-darwin `libdv-1.0.0`
</td>
<td>159</td>
</tr>
<tr>
<td>
x86_64-darwin `lynx-2.8.9rel.1`
</td>
<td>129</td>
</tr>
<tr>
<td>
x86_64-darwin `shared-mime-info-2.2`
</td>
<td>124</td>
</tr>
<tr>
<td>
x86_64-darwin `geos-3.11.2`
</td>
<td>107</td>
</tr>
<tr>
<td>
x86_64-darwin `postgresql-13.12`
</td>
<td>107</td>
</tr>
<tr>
<td>
x86_64-darwin `postgresql-15.4`
</td>
<td>107</td>
</tr>
<tr>
<td>
x86_64-darwin `postgresql-16.0`
</td>
<td>107</td>
</tr>
<tr>
<td>
x86_64-darwin `postgresql-12.16`
</td>
<td>104</td>
</tr>
<tr>
<td>
x86_64-darwin `postgresql-11.21`
</td>
<td>97</td>
</tr>
<tr>
<td>
x86_64-darwin `guile-3.0.9`
</td>
<td>91</td>
</tr>
<tr>
<td>
x86_64-darwin `source-highlight-3.1.9`
</td>
<td>73</td>
</tr>
<tr>
<td>
x86_64-darwin `gperf-3.0.4`
</td>
<td>72</td>
</tr>
<tr>
<td>
x86_64-darwin `usrsctp-0.9.5.0`
</td>
<td>65</td>
</tr>
<tr>
<td>
x86_64-darwin `v8-9.7.106.18`
</td>
<td>64</td>
</tr>
<tr>
<td>
x86_64-darwin `qtmultimedia-5.15.10`
</td>
<td>63</td>
</tr>
<tr>
<td>
x86_64-darwin `jemalloc-5.3.0`
</td>
<td>52</td>
</tr>
<tr>
<td>
x86_64-darwin `mecab-nodic-0.996`
</td>
<td>51</td>
</tr>
<tr>
<td>
x86_64-darwin `libiscsi-1.19.0`
</td>
<td>50</td>
</tr>
<tr>
<td>
x86_64-darwin `llvm-10.0.1`
</td>
<td>50</td>
</tr>
<tr>
<td>
x86_64-darwin `R-4.3.1`
</td>
<td>48</td>
</tr>
<tr>
<td>
x86_64-darwin `scdoc-1.11.2`
</td>
<td>40</td>
</tr>
<tr>
<td>
x86_64-darwin `libsecret-0.20.5`
</td>
<td>38</td>
</tr>
<tr>
<td>
x86_64-darwin `uw-imap-2007f`
</td>
<td>36</td>
</tr>
<tr>
<td>
x86_64-linux `compiler-rt-static-wasm32-unknown-wasi-16.0.6`
</td>
<td>34</td>
</tr>
<tr>
<td>
x86_64-linux `gnustep-base-1.28.0`
</td>
<td>34</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.38.0-XML-LibXML-2.0208`
</td>
<td>30</td>
</tr>
<tr>
<td>
x86_64-darwin `crystal-1.9.2`
</td>
<td>29</td>
</tr>
<tr>
<td>
x86_64-darwin `expect-5.45.4`
</td>
<td>27</td>
</tr>
<tr>
<td>
x86_64-darwin `gf2x-1.3.0`
</td>
<td>26</td>
</tr>
<tr>
<td>
x86_64-darwin `python-2.7.18.6`
</td>
<td>26</td>
</tr>
<tr>
<td>
x86_64-darwin `chicken-4.13.0`
</td>
<td>26</td>
</tr>
<tr>
<td>
x86_64-linux `pyside2-5.15.10`
</td>
<td>26</td>
</tr>
<tr>
<td>
x86_64-darwin `enchant-2.5.0`
</td>
<td>26</td>
</tr>
<tr>
<td>
x86_64-darwin `libgee-0.20.6`
</td>
<td>25</td>
</tr>
<tr>
<td>
x86_64-darwin `yaml-cpp-0.7.0`
</td>
<td>20</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.36.1-XML-LibXML-2.0208`
</td>
<td>19</td>
</tr>
<tr>
<td>
x86_64-darwin `source`
</td>
<td>18</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-uamqp-1.6.4`
</td>
<td>18</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-uamqp-1.6.4`
</td>
<td>18</td>
</tr>
<tr>
<td>
x86_64-darwin `vtk-9.2.6`
</td>
<td>18</td>
</tr>
<tr>
<td>
x86_64-darwin `inetutils-2.4`
</td>
<td>17</td>
</tr>
<tr>
<td>
x86_64-darwin `fmt-0.6.3.0`
</td>
<td>16</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-pyerfa-2.0.0.1`
</td>
<td>16</td>
</tr>
<tr>
<td>
x86_64-darwin `subversion-1.14.2`
</td>
<td>15</td>
</tr>
<tr>
<td>
x86_64-darwin `ffmpeg-4.4.4`
</td>
<td>15</td>
</tr>
<tr>
<td>
x86_64-darwin `jxrlib-1.1`
</td>
<td>15</td>
</tr>
<tr>
<td>
x86_64-darwin `audiofile-0.3.6`
</td>
<td>15</td>
</tr>
<tr>
<td>
x86_64-darwin `libsmi-0.5.0`
</td>
<td>13</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.38.0-Curses-1.37`
</td>
<td>12</td>
</tr>
<tr>
<td>
x86_64-darwin `aeson-1.5.6.0`
</td>
<td>12</td>
</tr>
<tr>
<td>
x86_64-darwin `mbedtls-3.4.1`
</td>
<td>12</td>
</tr>
<tr>
<td>
x86_64-darwin `netsurf-libparserutils-0.2.4`
</td>
<td>12</td>
</tr>
<tr>
<td>
x86_64-darwin `netpbm-11.3.4`
</td>
<td>11</td>
</tr>
<tr>
<td>
x86_64-darwin `aiger-1.9.9`
</td>
<td>11</td>
</tr>
<tr>
<td>
x86_64-linux `algol68g-3.3.22.tar.gz`
</td>
<td>10</td>
</tr>
<tr>
<td>
x86_64-darwin `nodejs-20.6.1`
</td>
<td>10</td>
</tr>
<tr>
<td>
x86_64-darwin `gengetopt-2.23`
</td>
<td>10</td>
</tr>
<tr>
<td>
x86_64-darwin `rlwrap-0.46.1`
</td>
<td>10</td>
</tr>
<tr>
<td>
x86_64-darwin `gecode-3.7.3`
</td>
<td>10</td>
</tr>
<tr>
<td>
x86_64-darwin `inline-c-cpp-0.5.0.1`
</td>
<td>9</td>
</tr>
<tr>
<td>
x86_64-darwin `ppl-1.2`
</td>
<td>9</td>
</tr>
<tr>
<td>
x86_64-darwin `ocaml4.14.1-bap-2.5.0`
</td>
<td>9</td>
</tr>
<tr>
<td>
x86_64-darwin `sfml-2.5.1`
</td>
<td>8</td>
</tr>
<tr>
<td>
x86_64-darwin `diskdev_cmds-593`
</td>
<td>8</td>
</tr>
<tr>
<td>
x86_64-darwin `texlive-dvisvgm.bin-2022`
</td>
<td>8</td>
</tr>
<tr>
<td>
x86_64-darwin `coinutils-2.11.9`
</td>
<td>8</td>
</tr>
<tr>
<td>
x86_64-darwin `brick-0.70.1`
</td>
<td>8</td>
</tr>
<tr>
<td>
x86_64-darwin `libb64-2.0.0.1`
</td>
<td>8</td>
</tr>
<tr>
<td>
x86_64-darwin `wolfssl-5.5.4`
</td>
<td>8</td>
</tr>
<tr>
<td>
x86_64-linux `omcompiler-1.18.0`
</td>
<td>8</td>
</tr>
<tr>
<td>
x86_64-darwin `inkscape-1.2.2`
</td>
<td>7</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-pyerfa-2.0.0.1`
</td>
<td>7</td>
</tr>
<tr>
<td>
x86_64-darwin `glm-0.9.9.8`
</td>
<td>6</td>
</tr>
<tr>
<td>
x86_64-darwin `chicken-sdl2-0.4.1`
</td>
<td>6</td>
</tr>
<tr>
<td>
x86_64-darwin `chicken-socket-0.3.3`
</td>
<td>6</td>
</tr>
<tr>
<td>
x86_64-darwin `dleyna-core-0.7.0`
</td>
<td>6</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.38.0-PathTools-3.75`
</td>
<td>6</td>
</tr>
<tr>
<td>
x86_64-darwin `iverilog-12.0`
</td>
<td>6</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-python-axolotl-curve25519-0.4.1.post2`
</td>
<td>6</td>
</tr>
<tr>
<td>
x86_64-darwin `cogl-1.22.8`
</td>
<td>5</td>
</tr>
<tr>
<td>
x86_64-darwin `aalib-1.4rc5`
</td>
<td>5</td>
</tr>
<tr>
<td>
x86_64-darwin `libicns-0.8.1`
</td>
<td>5</td>
</tr>
<tr>
<td>
x86_64-darwin `cvs-1.12.13`
</td>
<td>5</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-m2crypto-0.39.0`
</td>
<td>5</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-ffi-1.10.0`
</td>
<td>5</td>
</tr>
<tr>
<td>
x86_64-darwin `libAfterImage-1.20`
</td>
<td>5</td>
</tr>
<tr>
<td>
x86_64-darwin `augeas-1.12.0`
</td>
<td>5</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.36.1-IPC-ShareLite-0.17`
</td>
<td>5</td>
</tr>
<tr>
<td>
x86_64-darwin `coordgenlibs-3.0.2`
</td>
<td>5</td>
</tr>
<tr>
<td>
x86_64-linux `python3.10-onnxconverter-common-1.13.0`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-linux `python3.11-onnxconverter-common-1.13.0`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `exinst-base-0.9`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `plotutils-2.6`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `superlu-5.2.1`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `text_cmds-99`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `chicken-epoxy-0.2.2`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `stfl-0.24`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `tie-2.4`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-linux `deliantra-server-3.1`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `tecla-1.6.3`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `discount-2.2.7b`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `gcc-7.5.0`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `bup-0.33.2`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `spatial-math-0.2.7.0`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `foma-0.10.0alpha`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `telepathy-glib-0.24.2`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `lrzsz-0.12.20`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `microsoft-gsl-4.0.0`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-ndtypes-unstable-2019-08-01`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `liberasurecode-1.6.3`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `readstat-1.1.9`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-m2crypto-0.39.0`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `mcpp-2.7.2.1`
</td>
<td>4</td>
</tr>
<tr>
<td>
x86_64-darwin `lbfgs-0.1`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `encfs-1.9.5`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `unar-1.10.7`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `motif-2.3.8`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `libxml++-2.40.1`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `gcc-10.5.0`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `smpeg-0.4.5`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `gcc-9.5.0`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-sqlite3-1.4.2`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `hdf-4.2.15`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `llvm-11.1.0`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-nokogiri-1.10.3`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `moarvm-2023.08`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.36.1-Curses-1.37`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.38.0-DBM-Deep-2.0016`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.38.0-CSS-DOM-0.17`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-python-axolotl-curve25519-0.4.1.post2`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `catdvi-0.14`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-livestreamer-1.12.2`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-nokogiri-1.10.1`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-packaging-21.3`
</td>
<td>3</td>
</tr>
<tr>
<td>
x86_64-linux `gnat-11.4.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `liblinphone-5.2.98`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.11-msprime-1.2.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `qt-libs-20210531-git`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.10-pillow-9.5.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `dictd-1.13.1`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `skews-0.1.0.3`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.10-unstructured-inference-0.5.22`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `NSPlist-unstable-2017-04-11`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `aria2-1.36.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `rocksdb-6.23.3`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `ocaml-bs-4.06.1`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `CCEmuX-cct.jar`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `vorbis-tools-1.4.2`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `cctools-973.0.1`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `xqilla-2.3.4`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `btrfs-progs-6.5.1`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `deadbeef-1.9.5`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `wordnet-3.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `cdrtools-3.02a09`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `perl5.38.0-SDL-2.548`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `gforth-0.7.9_20230518`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `gcc-6.5.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `gcc-8.5.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-nio4r-2.5.8`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `petsc-3.19.2`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `pangomm-2.42.2`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.10-git-annex-adapter-0.2.2`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `tetex-3.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `Xaw3d-1.6.3`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `sym-0.13.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `HsSyck-0.53`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `EBTKS-unstable-2017-09-23`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `kakoune-unwrapped-2023.08.05`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.38.0-Mac-Pasteboard-0.011`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `coredns-1.11.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `the-foundation-1.6.1`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `llvm-7.1.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `lua5.1-mpack-1.0.9-0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `lua5.2-mpack-1.0.9-0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `lua5.4-mpack-1.0.9-0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `liblxi-1.20`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `libmcrypt-2.5.8`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `ruby3.1.4-glib2-3.4.1`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-aioopenssl-0.6.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `trellis-unstable-2022-09-14`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `dosbox-0.74-3`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `or-tools-9.4`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `premake5-5.0.0-beta2`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.10-typeguard-2.13.3`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `whereami-unstable-2022-02-18`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `gfan-0.6.2`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.10-pyvo-1.4`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.10-pomegranate-0.14.8`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-deal-solver-0.1.1`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.10-paramz-0.9.5`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-netCDF4-1.6.2`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-para-0.0.8`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `vectorscan-5.4.10.1`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.11-pyvo-1.4`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.11-pomegranate-0.14.8`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.11-paramz-0.9.5`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-netCDF4-1.6.2`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-para-0.0.8`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `python3.11-inkex-1.2.2`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-linux `rippled-1.9.4`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-sqlite3-1.4.4`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `scheme48-1.9.2`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `tcl-8.5.19`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `tbb-2021.8.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `pe-parse-2.0.0`
</td>
<td>2</td>
</tr>
<tr>
<td>
x86_64-darwin `age-1.1.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-proxmoxer-2.0.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `pv-1.7.24`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `mighty-metropolis-2.0.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `rose-trees-0.0.4.5`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-lmdb-0.5.3`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-mathematical-1.6.14`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `monero-cli-0.18.2.2`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `bazel-5.4.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `bird-lg-frontend-1.3.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `spooles-2.2`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `chicken-scheme2c-compatibility-1.8`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `gamin-0.1.10`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.38.0-IO-Pty-1.16`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `fpc-3.2.2`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-watchfiles-0.20.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `dovecot-2.3.21`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `opam-2.1.5`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `hevm-0.51.3`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `base16-bytestring-1.0.2.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `Glob-0.10.2`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `Diff-0.4.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `tokei-12.1.2`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `texinfo-4.13a`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `libshout-2.4.6`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-cool.io-1.7.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `rocksdb-7.10.2`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `gcc-4.8.5`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `jogl-2.4.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `gfortran-10.5.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `gfortran-4.8.5`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `gfortran-6.5.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `gfortran-7.5.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `gfortran-8.5.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `gfortran-9.5.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ORBit2-2.14.19`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `pkcs11-helper-1.29.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `async-refresh-0.3.0.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `epub-metadata-5.2`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `QuadProgpp-4b6bd65f09fbff99c172a86d6e96ca74449b323f`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `swisstable-0.1.0.3`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `posix-timer-0.3.0.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `posix-socket-0.3`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `select-0.4.0.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `libserdes-6.2.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `scas-0.5.5`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ocaml4.14.1-z3-4.8.17`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ustream-ssl-unstable-2023-02-25`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `llvm-8.0.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `llvm-9.0.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `lua5.3-mpack-1.0.9-0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `l-smash-2.14.5`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `cbc-2.10.4`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `gcab-1.6`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `antlr-2.7.7`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `texlive-pdfbook2.bin-1.4`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `texlive-mflua.bin-62774`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.9-ruamel-yaml-clib-0.2.7`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `odin-dev-2023-08`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `dosbox.desktop`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `SPIRV-LLVM-Translator-unstable-2022-05-04`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `jam-2.6.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.36.1-BDB-1.92`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.36.1-Math-Pari-2.030518`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.38.0-BDB-1.92`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `perl5.38.0-Math-Pari-2.030518`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `varnish-7.2.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-caio-0.9.13`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-pyheck-0.1.5`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-simpy-4.0.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-caio-0.9.13`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-aioopenssl-0.6.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-pyheck-0.1.5`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-simpy-4.0.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.11-ndtypes-unstable-2019-08-01`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `avr-stage-final-gcc-8.5.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `avr-stage-static-gcc-12.3.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `xmlrpc-c-1.51.07`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `lp_solve-5.5.2.11`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-gpgme-2.0.20`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-ffi-1.9.25`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-ffi-1.9.21`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-oj-2.18.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-thin-1.7.2`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `StormLib-9.22`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-msgpack-1.2.6`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `python3.10-pymupdf-1.22.5`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `rman-3.2`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `torsocks-2.3.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-linux `nixpkgs-metrics`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-grpc-1.53.0`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `ruby3.1.4-curses-1.4.4`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `proj-7.2.1`
</td>
<td>1</td>
</tr>
<tr>
<td>
x86_64-darwin `cxx-rs-1.0.94`
</td>
<td>1</td>
</tr>
</table>

Generated by [eval-report](https://github.com/nix-community/nix-review-tools/blob/master/eval-report)
