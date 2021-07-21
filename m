From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/mattermost: add secretFile option for declarative configs
Date: Wed, 21 Jul 2021 01:45:51 +0000
Message-ID: <117046.c883821021@nixpkgs.nixlore.dev>
In-Reply-To: <117046@nixpkgs.nixlore.dev>
References: <117046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117046#issuecomment-883821021
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/manual/nixos/stable/index.html#chap-contributing
you can also see why the test is failing by clicking details but its expired now
```
copying path '/nix/store/v7wl6gss5vc2gin9jj7h1zhsv2yskyfz-libxslt-1.1.34-bin' from 'https://cache.nixos.org'...
building '/nix/store/1lw3cf5z358kvcss5761kpk6ssb8l42a-options-docbook.xml.drv'...
building '/nix/store/zfkbi4n95yhmzprkvpn7bx2281jbvvdl-generated-docbook.drv'...
building '/nix/store/vmfidz0gkyf6rz3169mzlpj6fn4vfd6a-nixos-manual-combined.drv'...

manual-combined.xml:48310: element para: Relax-NG validity error : Did not expect element para there
 48306  </para><para><emphasis>Type:</emphasis> boolean</para><para><emphasis>Default:</emphasis> <literal>
 48307          false
 48308        </literal></para><para><emphasis>Declared by:</emphasis></para><simplelist><member><filename xlink:href="https://github.com/NixOS/nixpkgs/blob/release-21.05/nixos/modules/services/web-apps/mattermost.nix">
 48309                &lt;nixpkgs/nixos/modules/services/web-apps/mattermost.nix&gt;
 48310              </filename></member></simplelist></listitem></varlistentry><varlistentry><term xlink:href="#opt-services.mattermost.secretFile" xml:id="opt-services.mattermost.secretFile"><option>services.mattermost.secretFile</option></term><listitem><para>Path to a json file containing secret config values which should
 48311  not be written into the Nix store. If it is not null (the default)
 48312  and <xref linked="services.mattermost.mutableConfig">mutableConfig</xref>

manual-combined.xml:48310: element para: Relax-NG validity error : Expecting element example, got para
 48306  </para><para><emphasis>Type:</emphasis> boolean</para><para><emphasis>Default:</emphasis> <literal>
 48307          false
 48308        </literal></para><para><emphasis>Declared by:</emphasis></para><simplelist><member><filename xlink:href="https://github.com/NixOS/nixpkgs/blob/release-21.05/nixos/modules/services/web-apps/mattermost.nix">
 48309                &lt;nixpkgs/nixos/modules/services/web-apps/mattermost.nix&gt;
 48310              </filename></member></simplelist></listitem></varlistentry><varlistentry><term xlink:href="#opt-services.mattermost.secretFile" xml:id="opt-services.mattermost.secretFile"><option>services.mattermost.secretFile</option></term><listitem><para>Path to a json file containing secret config values which should
 48311  not be written into the Nix store. If it is not null (the default)
 48312  and <xref linked="services.mattermost.mutableConfig">mutableConfig</xref>

manual-combined.xml:48310: element para: Relax-NG validity error : Expecting element bridgehead, got para
 48306  </para><para><emphasis>Type:</emphasis> boolean</para><para><emphasis>Default:</emphasis> <literal>
 48307          false
 48308        </literal></para><para><emphasis>Declared by:</emphasis></para><simplelist><member><filename xlink:href="https://github.com/NixOS/nixpkgs/blob/release-21.05/nixos/modules/services/web-apps/mattermost.nix">
 48309                &lt;nixpkgs/nixos/modules/services/web-apps/mattermost.nix&gt;
 48310              </filename></member></simplelist></listitem></varlistentry><varlistentry><term xlink:href="#opt-services.mattermost.secretFile" xml:id="opt-services.mattermost.secretFile"><option>services.mattermost.secretFile</option></term><listitem><para>Path to a json file containing secret config values which should
 48311  not be written into the Nix store. If it is not null (the default)
 48312  and <xref linked="services.mattermost.mutableConfig">mutableConfig</xref>

manual-combined.xml:48310: element para: Relax-NG validity error : Element para has extra content: text
 48306  </para><para><emphasis>Type:</emphasis> boolean</para><para><emphasis>Default:</emphasis> <literal>
 48307          false
 48308        </literal></para><para><emphasis>Declared by:</emphasis></para><simplelist><member><filename xlink:href="https://github.com/NixOS/nixpkgs/blob/release-21.05/nixos/modules/services/web-apps/mattermost.nix">
 48309                &lt;nixpkgs/nixos/modules/services/web-apps/mattermost.nix&gt;
 48310              </filename></member></simplelist></listitem></varlistentry><varlistentry><term xlink:href="#opt-services.mattermost.secretFile" xml:id="opt-services.mattermost.secretFile"><option>services.mattermost.secretFile</option></term><listitem><para>Path to a json file containing secret config values which should
 48311  not be written into the Nix store. If it is not null (the default)
 48312  and <xref linked="services.mattermost.mutableConfig">mutableConfig</xref>

manual-combined.xml:48310: element para: Relax-NG validity error : Expecting element annotation, got para
 48306  </para><para><emphasis>Type:</emphasis> boolean</para><para><emphasis>Default:</emphasis> <literal>
 48307          false
 48308        </literal></para><para><emphasis>Declared by:</emphasis></para><simplelist><member><filename xlink:href="https://github.com/NixOS/nixpkgs/blob/release-21.05/nixos/modules/services/web-apps/mattermost.nix">
 48309                &lt;nixpkgs/nixos/modules/services/web-apps/mattermost.nix&gt;
 48310              </filename></member></simplelist></listitem></varlistentry><varlistentry><term xlink:href="#opt-services.mattermost.secretFile" xml:id="opt-services.mattermost.secretFile"><option>services.mattermost.secretFile</option></term><listitem><para>Path to a json file containing secret config values which should
 48311  not be written into the Nix store. If it is not null (the default)
 48312  and <xref linked="services.mattermost.mutableConfig">mutableConfig</xref>

manual-combined.xml fails to validate
```
