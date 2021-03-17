From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.mps: fix license
Date: Wed, 17 Mar 2021 10:33:11 +0000
Message-ID: <111737.c800974043@nixpkgs.nixlore.dev>
In-Reply-To: <111737@nixpkgs.nixlore.dev>
References: <111737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111737#issuecomment-800974043
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's somewhat unclear: https://www.jetbrains.com/legal/docs/mps/license.html mentions "All content of MPS except Third Party Software" is provided under the APL, but refers to the `license` folder for the licenses of the "Third Party Software". These are:

MIT license:
* rngom_license.txt
* winp_license.txt
* bcprov-jdk15on-155_license.txt
* isorelax_license.txt
* slf4j_license.txt

Apache 2:
* ant_license.txt
* batik-all_license.txt
* cglib-nodep_license.txt
* cli-parser_license.txt
* commons-codec_license.txt
* commons-collections_license.txt
* commons-compress_license.txt
* commons-imaging_license.txt
* commons-lang_license.txt
* commons-logging_license.txt
* delight-nashorn-sandbox_license.txt
* diffutils_license.txt
* fluent-hc_license.txt
* gson_license.txt
* guava_license.txt
* httpclient_license.txt
* httpcore_license.txt
* httpmime_license.txt
* jetbrains-ideframework_license.txt
* kotlin-reflect_license.txt
* kotlin-stdlib-jdk7_license.txt
* kotlin-stdlib-jdk8_license.txt
* kotlin-stdlib_license.txt
* kotlin-test_license.txt
* kotlinx-coroutines-core_license.txt
* kotlinx-coroutines-jdk8_license.txt
* netty_license.txt
* objensis_license.txt
* sqlite-jdbc_license.txt
* stax-api_license.txt
* velocity_license.txt
* xerces_license.txt
* xml-apis_license.txt
* xmlbeans_license.txt
* xmlgraphics_license.txt
* xml-resolver_license.txt
* commons-httpclient-patched_license.txt
* error_prone_annotations_license.txt
* fst_license.txt
* javassist_license3.txt
* jetpad_license.txt
* lz4_license.txt
* imgscalr_license.txt
* ini4j_license.txt
* jackson-annotations_license.txt
* jackson-core_license.txt
* jackson-databind_license.txt
* log4j_license.txt
* nekohtml_license.txt
* snakeyaml_license.txt
* streamex_license.txt
* xmlrpc_license.txt

BSD:
* asm_license.txt
* automation_license.txt
* common-image_license.txt
* common-io_license.txt
* common-lang_license.txt
* hamcrest-core_license.txt
* imageio-core_license.txt
* imageio-metadata_license.txt
* imageio-tiff_license.txt
* jdom_license.txt
* jaxen_license.txt
* jforms_license.txt
* jing_license.txt
* jsch_license.txt
* microba_license.txt
* miglayout-core_license.txt
* miglayout-swing_license.txt
* nanoxml_license.txt
* picoContainer_license.txt
* proxy-vole_license.txt
* purejavacomm_license.txt
* trang-core_license.txt
* XStream_license.txt 
* 
Eclipse Public License v1:
* ecj_license.txt
* pty4j_license.txt
* junit_license.txt

Mixed apache/BSD/MIT:
* groovy-all_license.txt

CDDL:
* javahelp_license.txt
* wadl-core_license.txt

Apache 1:
* javassist_license1.txt
* oromatcher_license.txt

LGPL:
* javassist_license2.txt
* jediterm-pty_license.txt
* jna_license.txt
* jna-platform_license.txt
* swingx_license.txt
* trove_license.txt

CC AT 2.5
* jcip-annotations_license.txt

Mixed
* mps_license.txt

Public domain:
* xpp3_license.txt

AFAICS it's fair to consider the aggregate to be ASL2.0
